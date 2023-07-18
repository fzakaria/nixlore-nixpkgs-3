From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Tue, 18 Jul 2023 02:25:54 +0000
Message-ID: <34084.c1639181024@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-1639181024
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Curious, have you been using `chrome-remote-desktop` on NixOS since then?

I was using it 6 months ago at my graduate school lab machine. But after graduation, I had no time to package 
`chrome-remote-desktop` because I was adapting to my first job.

> Curious how much work you think might be remaining.

The remaining problem is that `https://dl.google.com/linux/direct/chrome-remote-desktop_current_amd64.deb` is a moving target which means 1) its `sha256` changes often and 2) one needs a bit of knowledge to fix the nix code to adapt to the changes in the deb file. I heard that there are packages with similar problems but I had no time to invest further.
