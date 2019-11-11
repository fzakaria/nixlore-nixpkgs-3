From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python test driver does not handle incomplete shell syntax
Date: Mon, 11 Nov 2019 12:46:50 +0000
Message-ID: <73141.c552431872@nixpkgs.nixlore.dev>
In-Reply-To: <73141@nixpkgs.nixlore.dev>
References: <73141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73141#issuecomment-552431872
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a regression that is specific to the python version of the test driver, is it? I tried the same things on the perl driver and get the same results.

Do you have any suggestions on how we could provide some safety from such effects for the user of the test driver shell?
