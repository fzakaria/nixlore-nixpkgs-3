From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] add gstreamer 1.2.1
Date: Thu, 02 Jan 2014 13:35:12 +0000
Message-ID: <1403.c31452701@nixpkgs.nixlore.dev>
In-Reply-To: <1403@nixpkgs.nixlore.dev>
References: <1403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1403#issuecomment-31452701
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303 , thanks for figure it out.
I  add withSystemLibav option and orc to buildInputs, 
but IMHO withSystemLibav should default to false, since upstream strongly againest it.
