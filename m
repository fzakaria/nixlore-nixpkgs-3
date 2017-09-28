From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: remove references to gcc
Date: Thu, 28 Sep 2017 07:44:19 +0000
Message-ID: <29892.c332755593@nixpkgs.nixlore.dev>
In-Reply-To: <29892@nixpkgs.nixlore.dev>
References: <29892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29892#issuecomment-332755593
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Targeting `stdenv.cc` seems like a more general approach. Does that work?
