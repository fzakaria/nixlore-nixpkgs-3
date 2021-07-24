From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document why there is no JRE or a jre_headless for java derivations after 8
Date: Sat, 24 Jul 2021 16:05:52 +0000
Message-ID: <79490.c886073156@nixpkgs.nixlore.dev>
In-Reply-To: <79490@nixpkgs.nixlore.dev>
References: <79490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79490#issuecomment-886073156
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I thought about that issue again. I wonder if it really makes sense to have an individual jre for each application. As these jre are unlikely to match they'd need to be downloaded for every application where as a generic jre could be shared by most of the applications.
