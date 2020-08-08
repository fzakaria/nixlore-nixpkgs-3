From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Support socket activated session dbus
Date: Sat, 08 Aug 2020 22:55:01 +0000
Message-ID: <67942.c670982357@nixpkgs.nixlore.dev>
In-Reply-To: <67942@nixpkgs.nixlore.dev>
References: <67942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942#issuecomment-670982357
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I'm a bit worried about the issue I mentioned in https://github.com/NixOS/nixpkgs/pull/67942#issuecomment-564275008. I don't really understand how that could happen just from adding the hook, though. But perhaps it would be worth putting the change in staging for testing, if it doesn't work then I suppose the commit can always be reverted in the staging branch.
