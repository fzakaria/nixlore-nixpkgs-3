From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python build support scripts uses bash 4 features, but stdenvNative may lack bash 4
Date: Thu, 05 Jun 2014 18:56:24 +0000
Message-ID: <2835.c45259725@nixpkgs.nixlore.dev>
In-Reply-To: <2835@nixpkgs.nixlore.dev>
References: <2835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2835#issuecomment-45259725
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My mistake. -A is an associative array, which is a bash 4.0 feature.
