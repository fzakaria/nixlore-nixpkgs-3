From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haproxy: PCRE and LUA support via configurable options
Date: Wed, 29 Mar 2017 10:31:02 +0000
Message-ID: <24380.c290049959@nixpkgs.nixlore.dev>
In-Reply-To: <24380@nixpkgs.nixlore.dev>
References: <24380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24380#issuecomment-290049959
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. So I guess it's time to celebrate. :)

I also made a mistake with the default values of `useLua` and `usePcre` and forgot to use the proper library. This is fixed now in the cleaned up commits. I hope I got everything alright now.
