From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] libvorbis: fix 404'ing patch
Date: Fri, 01 May 2020 18:09:36 +0000
Message-ID: <86485.c622498659@nixpkgs.nixlore.dev>
In-Reply-To: <86485@nixpkgs.nixlore.dev>
References: <86485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86485#issuecomment-622498659
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @veprbl -- Should 19.03 go to staging-19.03 or release-19.03, considering it's EOL? And should 19.09 go to release-19.09, or staging-19.09?

Sorry for not answering this question earlier. My understanding is that there is not much point in applying changes that cause rebuilds to those older branches. That requires extra work that is usually done by other community members. That includes actually testing these backports or making sure that the channels are not blocked or managing the staging workflow.
