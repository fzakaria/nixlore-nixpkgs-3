From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix hostapd's place in systemd dependency tree.
Date: Wed, 10 Oct 2018 14:54:35 +0000
Message-ID: <45464.c428604211@nixpkgs.nixlore.dev>
In-Reply-To: <45464@nixpkgs.nixlore.dev>
References: <45464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45464#issuecomment-428604211
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qknight I have updated the PR as you suggested (retaining the after clause). Thanks for you analysis. (Also I reread the systemd.unit manpage, and my assertation above that "BindsTo" effects subsume those of "after" is wrong, hence it's still needed)
