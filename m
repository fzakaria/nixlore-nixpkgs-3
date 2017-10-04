From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vagrant: 1.9.5 -> 2.0.0
Date: Wed, 04 Oct 2017 15:22:04 +0000
Message-ID: <30017.c334191941@nixpkgs.nixlore.dev>
In-Reply-To: <30017@nixpkgs.nixlore.dev>
References: <30017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30017#issuecomment-334191941
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zzamboni you could probably make this assumption on os x to get it working. On NixOS we have to patch libraries anyway, so replacing seems the better choice since we get a control regarding security updates and a smaller package.
