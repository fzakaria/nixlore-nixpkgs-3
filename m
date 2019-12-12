From: "nuance" <nuance@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Thu, 12 Dec 2019 04:15:47 +0000
Message-ID: <75079.c564842299@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-564842299
X-GitHub-Login: nuance
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The weird part to me is tensorflow seems to find the gpu / cuda without that flag set - is it a byproduct of how it’s being linked?
