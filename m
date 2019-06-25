From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-launch-1.0 prints printf usage on run
Date: Tue, 25 Jun 2019 10:43:50 +0000
Message-ID: <63751.c505389903@nixpkgs.nixlore.dev>
In-Reply-To: <63751@nixpkgs.nixlore.dev>
References: <63751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63751#issuecomment-505389903
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`printf "$_tmp"` might be a suitable fix for now.
