
# 📄 MisolaInTheCloud CV Portfolio

This is my professional **CV portfolio website** deployed on **AWS Cloud** using **S3 and CloudFront (CDN)**, styled with **HTML & CSS**, and fully automated with **Terraform**.  

This project demonstrates my journey from **Digital Marketing → CRM Management → Cloud Engineering**, while showcasing my ability to design, deploy, and manage scalable cloud infrastructure.

---

## Features
- **Responsive Portfolio Site**
  - Gold & Black theme for a premium look  
  - Hero banner, profile picture, sticky navbar  
  - Sections: **Summary, Skills, Transition Journey, Projects, Experience, Certifications, Education**  
  - Downloadable CV (`MisolaInTheCloudCV.pdf`)  

- **Cloud Deployment**
  - Static files hosted on **Amazon S3**  
  - Delivered globally via **Amazon CloudFront** (CDN) with HTTPS  
  - Optimized for performance and availability  

- **Infrastructure as Code**
  - Automated provisioning using **Terraform**  
  - Auto-sync of updates (`index.html`, `styles.css`, CV PDF) with **AWS CLI**  
  - Reusable IaC for future improvements  

---

## Tech Stack
- **Frontend:** HTML, CSS (custom theme + Bulma base)  
- **Cloud:** AWS S3, AWS CloudFront  
- **IaC & Automation:** Terraform, AWS CLI  
- **Version Control:** GitHub  

---

## Deployment Workflow
1. Designed CV portfolio using **HTML & CSS**  
2. Provisioned **S3 bucket** and **CloudFront distribution** via **Terraform**  
3. Implemented **bucket policy + OAI** for secure file access  
4. Configured `null_resource` with **AWS CLI sync** to push updates automatically  
5. Outputs:
   - S3 bucket name  
   - CloudFront domain (live site)  

---

## 📂 Repo Structure
── index.html # Main CV portfolio site
├── styles.css # Custom styling (gold/black theme)
├── MisolaInTheCloudCV.pdf # Downloadable CV
├── profile.jpg # Profile picture
├── main.tf # Terraform config (S3 + CloudFront)
├── variables.tf # Input variables
├── outputs.tf # Terraform outputs
└── README.md # Documentation


---

## 🌍 Live Demo
Deployed via CloudFront:  
➡️ `https://d3qu1b2g2l0jgd.cloudfront.net/`  

---

## Resume Highlights
- **AWS S3 + CloudFront:** Hands-on experience hosting and distributing static websites  
- **Terraform (IaC):** Automated cloud infrastructure provisioning  
- **Cloud Project Showcase:** Transition journey from CRM & Marketing into Cloud Engineering  
- **Professional Branding:** Designed a recruiter-friendly online CV portfolio  

---

