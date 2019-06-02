From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wordpress: create module to replace the httpd subservice
Date: Sun, 02 Jun 2019 14:49:43 +0000
Message-ID: <62175.c498037755@nixpkgs.nixlore.dev>
In-Reply-To: <62175@nixpkgs.nixlore.dev>
References: <62175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62175#issuecomment-498037755
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a problem in current NixOS in general, that all services really only support one instance, even if oftentimes multiple could be wanted. If people need this, then I think we should support it in the NixOS modules, and not make people use NixOS containers for that, especially because interacting with services in NixOS containers is much more troublesome (I think, I haven't used NixOS containers a lot).
