From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Sat, 28 Mar 2020 09:39:05 +0000
Message-ID: <82939.c605420007@nixpkgs.nixlore.dev>
In-Reply-To: <82939@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#issuecomment-605420007
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things done now:

- Got the plugins working. I just needed to enforce the usage of the environment variable in the mediastreamer patch. Now H264 is enabled in Linphone.
- Formatted the files with `nixpkgs-fmt`. Also, sorted lists of arguments.
- Used `fetchFromGitLab`.
- Ran `nixpkgs-review pr 82939`. All good.

So, I think this is ready.
