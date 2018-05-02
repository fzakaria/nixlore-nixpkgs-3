From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: question: apt-proxy equivalent for NixOS?
Date: Wed, 02 May 2018 09:08:12 +0000
Message-ID: <39851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39851
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When building docker images from scratch repeatedly, I am hitting cache.nixos.org quite hard (because the store in inside the docker image as opposed to on the host). Is there a way to setup a proxy on NixOS such that I don't do this repeatedly? I.e., I just want to have a 100GB cache or so.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39851
