From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapPython: drop python suffixes
Date: Fri, 22 Apr 2016 16:47:09 +0000
Message-ID: <14900.c213505907@nixpkgs.nixlore.dev>
In-Reply-To: <14900@nixpkgs.nixlore.dev>
References: <14900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14900#issuecomment-213505907
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think so too but I can imagine no good test plan short of "let's throw this at Hydra and see what happens". Also I imagine there might be ad-hoc fixes of this issue here and there which should be cleaned up but I haven't found any through several quick greps...
