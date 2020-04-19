From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 4.1.0 -> 4.1.1
Date: Sun, 19 Apr 2020 18:20:45 +0000
Message-ID: <84823.c616200542@nixpkgs.nixlore.dev>
In-Reply-To: <84823@nixpkgs.nixlore.dev>
References: <84823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84823#issuecomment-616200542
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Apart from a minor configuration issue (`services.httpd.virtualHosts` not accepting an array anymore) and a custom package compilation error (supposedly caused by some kind of GCC incompatibility which I didn't investigate yet), I faced a problem with ACME setup (#85534). None of this is relevant to Redmine, though.
