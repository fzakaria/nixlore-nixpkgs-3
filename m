From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: add trust paths
Date: Sat, 25 Apr 2020 18:00:30 +0000
Message-ID: <86011.c619418019@nixpkgs.nixlore.dev>
In-Reply-To: <86011@nixpkgs.nixlore.dev>
References: <86011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86011#issuecomment-619418019
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that Fedora does something entirely different https://fedoraproject.org/wiki/Features/SharedSystemCertificates:SubTasks
```
Dtrust_paths=/etc/pki/ca-trust/source:/usr/share/pki/ca-trust-source
