From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staruml: unable to load old files, broken devtools, locale warnings
Date: Sat, 26 May 2018 11:21:40 +0000
Message-ID: <40585.c392254924@nixpkgs.nixlore.dev>
In-Reply-To: <40585@nixpkgs.nixlore.dev>
References: <40585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40585#issuecomment-392254924
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steveeJ It may be that what I experienced isn't related to your problem, I'm also not an expert on this. In my case, the only address space is the one of the process that dynamically loads libsystemd.so. So it isn't about two different processes.
