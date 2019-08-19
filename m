From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Mon, 19 Aug 2019 08:26:37 +0000
Message-ID: <65069.c522466946@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-522466946
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @wizzup, 

I took some time to make the extra steps. This driver is a pure mess with 32bit and 64bit binaries in the same packages, and requires to find its stuff in fixed locations.

My best attempt at the moment is available in https://github.com/layus/nixpkgs/tree/canon-merge, and can be easily tested as per the instructions in 
https://github.com/layus/nixpkgs/commit/13df34121652fb7c16076ec83046cdffbce0c229

Could you test it and debug/give feedback ? I own no such printer.
