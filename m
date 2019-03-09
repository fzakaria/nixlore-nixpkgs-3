From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] fix buildbot
Date: Sat, 09 Mar 2019 08:14:57 +0000
Message-ID: <56447.c471156994@nixpkgs.nixlore.dev>
In-Reply-To: <56447@nixpkgs.nixlore.dev>
References: <56447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56447#issuecomment-471156994
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well that sucks , the test case which is failing is different but both times a shutil copy step fails which seems to be used to prepare a test environment in /tmp/.
I am unsure where this error could come from.
