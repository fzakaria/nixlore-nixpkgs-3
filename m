From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: Fix regression from 29caa185a7e4aaa0d621a4f117f3e8f653261fda
Date: Fri, 30 Sep 2016 15:40:09 +0000
Message-ID: <19054.c250777995@nixpkgs.nixlore.dev>
In-Reply-To: <19054@nixpkgs.nixlore.dev>
References: <19054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19054#issuecomment-250777995
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg oh, and the default for `lightdm` is to use the alphabetical lowest session? That makes sense! But I think we shouldn't rely on that, and instead fix `windowManager.default`.
