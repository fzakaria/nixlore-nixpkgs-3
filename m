From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move note from COPYING into new file COPYING-NOTICE
Date: Sun, 15 Jul 2018 22:00:22 +0000
Message-ID: <43575.c405121617@nixpkgs.nixlore.dev>
In-Reply-To: <43575@nixpkgs.nixlore.dev>
References: <43575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43575#issuecomment-405121617
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think one of the main draws of the GitHub thing is that the legalese in these license files is not really intended for general human consumption, but rather for lawyers. Ours happens to be particularly simple to interpret, but I think most people's eyes glaze over as soon as they see anything resembling a license, especially if it has a bunch of all-caps nonsense down at the bottom 😄

Furthermore, most people who are aware of software licenses have a general picture of MIT/BSD/Apache/GPL and what they mean in broad strokes, but what's confusing is that the MIT license doesn't actually say MIT anywhere in the text. So unless you're very familiar with what it looks like, or your eyes don't glaze over when you read legalese, you don't actually know at a glance that this is an MIT-licensed project.

So I do actually think that the GitHub license explainer widget is far more useful than the raw text, which nobody ever reads, and only experienced FOSS contributors can recognize easily.
