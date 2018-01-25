From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpackPhase: Handle sources starting with a hyphen
Date: Thu, 25 Jan 2018 10:45:52 +0000
Message-ID: <34247.r91478242@nixpkgs.nixlore.dev>
In-Reply-To: <34247@nixpkgs.nixlore.dev>
References: <34247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34247#pullrequestreview-91478242
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`stripHash "$fn"` may leave hyphen in front…

It looks like this PR is enough to support such source names.

Reviewed-by: orivej <orivej@users.noreply.github.com>
