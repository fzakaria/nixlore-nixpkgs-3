From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patch upstream to correctly handle install_data/data_files in Python
Date: Sat, 31 Aug 2019 13:19:30 +0000
Message-ID: <4968.c526830112@nixpkgs.nixlore.dev>
In-Reply-To: <4968@nixpkgs.nixlore.dev>
References: <4968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4968#issuecomment-526830112
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this issue was opened we've changed how we install packages (we use wheels since 2015). Even so, the issue is still valid. See e.g. https://github.com/NixOS/nixpkgs/issues/23438. Closing this one in favor of that issue.
