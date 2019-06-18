From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffado: prevent build tools from leaking into closure
Date: Tue, 18 Jun 2019 01:21:04 +0000
Message-ID: <63393.c502908043@nixpkgs.nixlore.dev>
In-Reply-To: <63393@nixpkgs.nixlore.dev>
References: <63393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63393#issuecomment-502908043
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By splitting `libxmlxx3` into even more outputs, I managed to get the size down to 62234864B (62M). I would say that was pretty successful when we started on 914M,
