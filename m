From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Wed, 03 Feb 2016 09:43:16 +0000
Message-ID: <7701.c179127479@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-179127479
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found an unused darwin machine at work to test this on... and it's not even terribly broken: with these hacks https://github.com/NixOS/nixpkgs/compare/closure-size...dezgeg:multiout-darwin GNU hello and bunch of other things build successfully.
