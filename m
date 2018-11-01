From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightstep-tracer-cpp: 0.36 -> 0.8.1
Date: Thu, 01 Nov 2018 08:55:04 +0000
Message-ID: <49572.c434975278@nixpkgs.nixlore.dev>
In-Reply-To: <49572@nixpkgs.nixlore.dev>
References: <49572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49572#issuecomment-434975278
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only envoy, which is currently broken, depends on this, so not possible to test dependents as-is. .so looks OK from minimal inspection.
