From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package: update vdirsyncer to account for the new rust dependancy
Date: Tue, 26 Dec 2017 17:51:08 +0000
Message-ID: <33050.c353994593@nixpkgs.nixlore.dev>
In-Reply-To: <33050@nixpkgs.nixlore.dev>
References: <33050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33050#issuecomment-353994593
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, unfortunately rustc seems to panic quite a lot in nondeterministic fashion :-(. I'm not sure why that is but I eventually succeeded building the package (with sandboxing enabled) after retrying a few times.
The panics happen with other packages too so I don't think it's something specific to vdirsyncer but other than retrying I don't know of any other work around.
