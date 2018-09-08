From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 68.0.3440.106 -> 69.0.3497.81
Date: Sat, 08 Sep 2018 19:03:39 +0000
Message-ID: <46348.c419665789@nixpkgs.nixlore.dev>
In-Reply-To: <46348@nixpkgs.nixlore.dev>
References: <46348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46348#issuecomment-419665789
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat the problem is in gn version. Sad thing is that if we backport changes to it, it'll trigger huge rebuild. Will it be ok if we import newer gn just for chromium?
