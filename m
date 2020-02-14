From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Marcus7070/spyder
Date: Fri, 14 Feb 2020 06:27:16 +0000
Message-ID: <80084.c586117660@nixpkgs.nixlore.dev>
In-Reply-To: <80084@nixpkgs.nixlore.dev>
References: <80084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80084#issuecomment-586117660
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds but needs more checking.

Still to do (notes to myself):

- [x] double check `setup.py`s etc. to make sure I haven't missed any dependencies or put test deps in buildInputs
- [x] test each changed attribute with all python versions
- [x] update meta.broken, some of these have discontinued python 2
- [ ] grep for other packages that use these and test them too
- [x] cq-editor (which uses spyder) complains `from spyder.widgets.sourcecode.codeeditor import  CodeEditor\ ModuleNotFoundError: No module named 'spyder.widgets.sourcecode'`
