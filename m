From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: expose cc-wrapper script
Date: Tue, 27 Aug 2019 18:58:37 +0000
Message-ID: <65813.c525438206@nixpkgs.nixlore.dev>
In-Reply-To: <65813@nixpkgs.nixlore.dev>
References: <65813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65813#issuecomment-525438206
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are meant to call cc-wrapper and each compiler separately.

If I understand correctly, this is exactly what @davidtwco is looking to do. The name `extraCCs` is a bit misleading. See the first link in https://github.com/NixOS/nixpkgs/pull/65813#issuecomment-523656621
