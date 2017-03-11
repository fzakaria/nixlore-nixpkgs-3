From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: do not recursively remove all directories in the path
Date: Sat, 11 Mar 2017 15:02:51 +0000
Message-ID: <23661.c285872028@nixpkgs.nixlore.dev>
In-Reply-To: <23661@nixpkgs.nixlore.dev>
References: <23661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23661#issuecomment-285872028
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an updated version adding the `enable` flag. I enable it by default if a dhparam is set, in order not to break existing installations (like @3noch 's)

Does that look good to you, or do you think it should default to false even if `dhparams.params` is not empty?
