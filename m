From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add uim: A multilingual input method framework.
Date: Fri, 25 Jul 2014 12:57:57 +0000
Message-ID: <2450.c50145029@nixpkgs.nixlore.dev>
In-Reply-To: <2450@nixpkgs.nixlore.dev>
References: <2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2450#issuecomment-50145029
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that some input methods require to start daemons to support legacy X applications. Installing input methods by default increases running daemons on NixOS.
