From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Sat, 07 Dec 2019 14:20:53 +0000
Message-ID: <36759.c562855239@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-562855239
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I see your point about upstream patches. Always nice upstream, but sometimes not worth it. Setting `ANDROID_HOME` with `wrapProgram` sounds reasonable. Will setting `ANDROID_HOME` fix the crash?
