From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] untrunc: init at 2018.01.13
Date: Thu, 01 Mar 2018 19:42:14 +0000
Message-ID: <36167.c369707200@nixpkgs.nixlore.dev>
In-Reply-To: <36167@nixpkgs.nixlore.dev>
References: <36167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36167#issuecomment-369707200
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erikarvstedt no, that is fine. The build is marked as unsupported on darwin as dependencies are supported. We can safely assume that platforms supporting libav are likely to support untrunc as well.
