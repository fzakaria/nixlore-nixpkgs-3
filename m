From: "fdeitylink" <fdeitylink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-studio-exporter: init at 1.0.0
Date: Tue, 22 Dec 2026 17:51:39 +0000
Message-ID: <605875.c7961589315@nixpkgs.nixlore.dev>
In-Reply-To: <605875@nixpkgs.nixlore.dev>
References: <605875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605875#issuecomment-7961589315
X-GitHub-Login: fdeitylink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this builds successfully for Darwin, it does not load correctly, so I've made this Linux-only for now. I'm unsure how to properly create the `.plugin` bundle structure for this to be loaded. If anyone has tips, I'm all ears! but otherwise happy to keep this Linux-only
