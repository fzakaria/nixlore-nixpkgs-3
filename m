From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nghttp2: 1.16.1 -> 1.17.0
Date: Sun, 11 Dec 2016 18:02:48 +0000
Message-ID: <21029.c266296859@nixpkgs.nixlore.dev>
In-Reply-To: <21029@nixpkgs.nixlore.dev>
References: <21029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21029#issuecomment-266296859
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We would need a different approach, as by default all parameters are passed as non-null (`callPackage` passes all available matching names).

EDIT: maybe allow two standard variants, for simplicity &ndash; one light as it's now to use in curl, and another using all the features. Still, it seems to make little sense to me until some packages actually uses the full version.
