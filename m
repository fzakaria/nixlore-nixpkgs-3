From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staruml: unable to load old files, broken devtools, locale warnings
Date: Sat, 26 May 2018 16:29:47 +0000
Message-ID: <40585.c392272318@nixpkgs.nixlore.dev>
In-Reply-To: <40585@nixpkgs.nixlore.dev>
References: <40585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40585#issuecomment-392272318
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnae 
> In my case, the only address space is the one of the process that dynamically loads libsystemd.so

Do you know which application does that in your case? Just to ensure we're on the same page: you can spawn multiple processes from the same application; each having their own address space
