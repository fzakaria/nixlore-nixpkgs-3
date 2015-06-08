From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM fails to start
Date: Mon, 08 Jun 2015 00:43:32 +0000
Message-ID: <8143.c109818759@nixpkgs.nixlore.dev>
In-Reply-To: <8143@nixpkgs.nixlore.dev>
References: <8143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8143#issuecomment-109818759
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Hm, indeed -- I can't think of a case when you want to enable `createHome` and don't care about permissions (i.e. for `nobody` `createHome` should be (and is, IIRC) unset). Maybe though this should just be a warning (like ones when you have changed user/group IDs).
