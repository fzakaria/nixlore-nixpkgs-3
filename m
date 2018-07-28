From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: do jumbo builds
Date: Sat, 28 Jul 2018 06:25:42 +0000
Message-ID: <43658.c408586495@nixpkgs.nixlore.dev>
In-Reply-To: <43658@nixpkgs.nixlore.dev>
References: <43658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43658#issuecomment-408586495
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't know why did it fail. `gn` separation shouldn't be the reason since I'm testing it on stable where  `gn` is still in Chromium bundle. I'll try to dig into this link issue in coming week - I'm very excited to get shorter build times for Chromium :) (not that it would make debugging any easier)
