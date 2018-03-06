From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firehol 3.1.5: package doesn't include firehol program by default
Date: Tue, 06 Mar 2018 23:26:57 +0000
Message-ID: <35139.c370966295@nixpkgs.nixlore.dev>
In-Reply-To: <35139@nixpkgs.nixlore.dev>
References: <35139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35139#issuecomment-370966295
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While writing this package I was only interested in `fireqos` and added this parameter to keep the package smaller. Setting it to `true` by default seems to be a bad decision. Changing it to `false` seems fine for me.
Please excuse my late response.
