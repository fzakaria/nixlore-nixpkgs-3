From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 17.03
Date: Wed, 01 Mar 2017 10:13:58 +0000
Message-ID: <23253.c283299870@nixpkgs.nixlore.dev>
In-Reply-To: <23253@nixpkgs.nixlore.dev>
References: <23253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23253#issuecomment-283299870
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pandas on i686 is a known upstream bug: https://github.com/pandas-dev/pandas/issues/14866 - I could remove the test for that platform if that's acceptable to @FRidh ?
