From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid syntax of GDM dconf profile
Date: Thu, 14 Mar 2019 01:28:33 +0000
Message-ID: <57616.c472668639@nixpkgs.nixlore.dev>
In-Reply-To: <57616@nixpkgs.nixlore.dev>
References: <57616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57616#issuecomment-472668639
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably concatenate our `system-db` definition with the original profile. And only when we are creating the database.
