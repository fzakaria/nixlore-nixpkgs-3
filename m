From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd service: Move mutable configs to /var
Date: Fri, 18 Dec 2015 13:32:14 +0000
Message-ID: <11809.c165779457@nixpkgs.nixlore.dev>
In-Reply-To: <11809@nixpkgs.nixlore.dev>
References: <11809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11809#issuecomment-165779457
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Won't this still risk running with stale data? (If/when libvirt ships new config files, they will not be installed to /var/lib/.)
