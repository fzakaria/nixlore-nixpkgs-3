From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy built against buggy OpenBLAS in 18.09 - should we follow numpy builds?
Date: Fri, 16 Nov 2018 09:58:10 +0000
Message-ID: <50407.c439342403@nixpkgs.nixlore.dev>
In-Reply-To: <50407@nixpkgs.nixlore.dev>
References: <50407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50407#issuecomment-439342403
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is a clear improvement, then I am not against backporting a newer version of OpenBLAS. However, from the linked numpy issue there is no clear improvement. It seems every release has its issues, and that we're trading one known issue (the one you're facing) for another threading issue. In that case I think it should be up to the user to choose the version that best suits them.
