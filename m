From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal installer: support cloud-init
Date: Wed, 18 Apr 2018 00:26:26 +0000
Message-ID: <39088.c382202018@nixpkgs.nixlore.dev>
In-Reply-To: <39088@nixpkgs.nixlore.dev>
References: <39088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39088#issuecomment-382202018
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't cloud-init block bootup until it manages to reach the metadata server? I can't recall exactly where I encountered that but IIRC it does.
