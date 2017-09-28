From: "evelant" <evelant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mongodb-tools: 3.0.12 -> 3.5.13
Date: Thu, 28 Sep 2017 01:08:06 +0000
Message-ID: <29884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29884
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Need to connect to newer mongodb databases with SSL

I could use a little help with this upgrade as I am new to NixOS. Despite the build output saying all of the tools were compiled with SSL they behave as if they were compiled without ssl (--ssl option is not there).

Also the build somehow contains a reference to go, so I added allowGoReference but I know that is not the correct solution. 

Thanks in advance for any help.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29884
base-commit: 35c15d4a61be8e9fb56410077c16dfb092e4ae1b
