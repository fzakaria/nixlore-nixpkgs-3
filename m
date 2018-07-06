From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: npm electron-packager build to /lib64 location
Date: Fri, 06 Jul 2018 04:30:23 +0000
Message-ID: <43098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43098
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description 
i build we-chat project with npm: 
https://github.com/geeeeeeeeek/electronic-wechat  
when i build the binary execute using: npm run build:linux  
it produce the binary file linked to /lib64/ld-linux-x86-64.so.2  

### Steps to reproduce  
git clone https://github.com/geeeeeeeeek/electronic-wechat  
npm run build:linux

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.52, NixOS, 18.03.132803.2f06e04b74e (Impala)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43098
