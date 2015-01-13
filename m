From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nodejs packages regression
Date: Tue, 13 Jan 2015 22:17:40 +0000
Message-ID: <5751.c69831802@nixpkgs.nixlore.dev>
In-Reply-To: <5751@nixpkgs.nixlore.dev>
References: <5751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5751#issuecomment-69831802
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More errors:

```
tar: package/dist/.module-cache/6848fc616f1bad70eee5ac1ca57681ac83061551.js: Cannot hard link to 'react-typeahead/dist/keyevent.js': No such file or directory
tar: package/dist/tokenizer/index.js: Cannot hard link to 'react-typeahead/dist/.module-cache/fce4d7f778699ec557918a20dc4a830fb903393f.js': No such file or directory
tar: package/dist/tokenizer/token.js: Cannot hard link to 'react-typeahead/dist/.module-cache/6b660003dbc0b5c134eeee6a98b3e9f05dbec1ed.js': No such file or directory
tar: package/dist/typeahead/index.js: Cannot hard link to 'react-typeahead/dist/.module-cache/eabc56d6d5c769c13b106f6b02c5321f135fae63.js': No such file or directory
tar: package/dist/typeahead/option.js: Cannot hard link to 'react-typeahead/dist/.module-cache/b61ab5f5d24d01066695d5b08d9ee629d97c9412.js': No such file or directory
tar: package/dist/typeahead/selector.js: Cannot hard link to 'react-typeahead/dist/.module-cache/39fbeb1e264efea2f8bf32e754912dcd88849b14.js': No such file or directory
tar: Exiting with failure status due to previous errors
```
