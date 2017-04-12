From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Wed, 12 Apr 2017 18:53:58 +0000
Message-ID: <24844.c293673913@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-293673913
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg True! That leaves us with `libGL` (`libglvnd` to the rescue but AMD proprietary drivers don't support it currently), `libEGL`, `libGLES` and others (some of those are still not supported by` libglvnd`, I don't remember exactly which, but they are planned) and, last but not least, cases when people want to force their library paths. Not sure about latter but it definitely could happen.
