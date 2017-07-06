From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Crash possibly due to broken hardware
Date: Thu, 06 Jul 2017 12:31:44 +0000
Message-ID: <27171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27171
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A server crashed for unknown reason with the following message:

`nmi iock error (debug interrupt ) for reason 61 on cpu 0 ` 

### Steps to reproduce
Motherboard: http://www.asrockrack.com/general/productdetail.asp?Model=C2550D4I#Specifications
Soldered CPU: Intel(R) Atom(TM) CPU  C2550  @ 2.41GHz

## Technical details

https://www.extremetech.com/computing/244074-intel-atom-c2000-bug-killing-products-multiple-manufacturers might be related. 

https://access.redhat.com/solutions/42261 describes the issue in some detail and basically says that one needs to contact the hardware vendor. 
* System: (NixOS: 17.03.git.aa03833 (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27171
