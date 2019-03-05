From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Tue, 05 Mar 2019 09:20:35 +0000
Message-ID: <56265.c469603681@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-469603681
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so much cleanups! But how to review all this?

I'd also suggest an alternative view for https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-468125090:
- section 1 - reviewed
- section 2 - not reviewed, but covered by tests, alphanumeric sorting
- section 3 - not reviewed, not covered, alphanumeric sorting

Then add some deadline, like 1 month. First two section are merged then, last section is merged in one more month. Or all merged in 1 month, maybe that would be easier. Anyway, we'll have a picture of maintainership healthiness.
