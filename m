From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use nixpkgs v8 for nodejs
Date: Thu, 05 Mar 2015 05:39:24 +0000
Message-ID: <6667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6667
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[A while ago](https://github.com/NixOS/nixpkgs/commit/925c75c68d72a51c858e59351e7b2b59affe9e5e), we commented out `inherit v8` from nodejs. 

I'm not an expert on node so I'm not clear when that's safe to uncomment, but it seems unfortunate that we have to build a separate v8 package just for node. Can someone who knows more weigh in on whether it's safe to uncomment, or leave more commentary in the package describing when it will be (or that it never will be and why)?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6667
