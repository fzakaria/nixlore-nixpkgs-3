From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: createHome does not set permissions
Date: Tue, 07 Mar 2017 23:48:55 +0000
Message-ID: <23619.c284898950@nixpkgs.nixlore.dev>
In-Reply-To: <23619@nixpkgs.nixlore.dev>
References: <23619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23619#issuecomment-284898950
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Yes, it does not and that is the problem. At least if you count owner and directories as permissions and not the mode, as that is done on creation. Again if the directory does not exist. :smiley:

I've create a PR to fix the problem, with a question: #23623
