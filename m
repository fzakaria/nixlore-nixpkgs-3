From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] A simple ADC downloader for upcoming darwin goodness
Date: Sun, 05 Oct 2014 00:15:15 +0000
Message-ID: <4327.c57922508@nixpkgs.nixlore.dev>
In-Reply-To: <4327@nixpkgs.nixlore.dev>
References: <4327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4327#issuecomment-57922508
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good idea. Packages in Nixpkgs must be installable automatically, and functions like `fetchadc` break that.
