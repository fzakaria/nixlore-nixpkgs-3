From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/manual: document auto-login
Date: Fri, 15 Mar 2019 14:03:10 +0000
Message-ID: <57561.c473297820@nixpkgs.nixlore.dev>
In-Reply-To: <57561@nixpkgs.nixlore.dev>
References: <57561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57561#issuecomment-473297820
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really want to duplicate every option in the manual itself? Domen’s suggestion sounds better to me:

> Issue tracker is good. I think these docs should be in autoLogin.enable description

Also, would not it be better to improve the option defaults as described in the issue?

> If only one displayManager and one windowManager is enabled, I'd expect the defaults to be set to automatically. The setup above seems unnecessarily verbose.
