From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Eliom 6 and various OCaml package updates
Date: Fri, 13 Jan 2017 07:00:17 +0000
Message-ID: <21261.c272375196@nixpkgs.nixlore.dev>
In-Reply-To: <21261@nixpkgs.nixlore.dev>
References: <21261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21261#issuecomment-272375196
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for testing, sternenseemann. The cursor issue is likely to be related to the `notty` update (see https://github.com/pqwy/notty/commit/6fdc17502efc0f0d6cf191e002add61e9c334e85). I tried to address it but maybe it would be simpler not to update `notty`.
