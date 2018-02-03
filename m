From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slade-git: init at 2018.01.29
Date: Sat, 03 Feb 2018 23:52:36 +0000
Message-ID: <34571.c362867014@nixpkgs.nixlore.dev>
In-Reply-To: <34571@nixpkgs.nixlore.dev>
References: <34571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34571#issuecomment-362867014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34571&attempt_id=aa8e24ee-1dac-4e05-875c-5bafee84dd6d)

Partial log (click to expand)
```
gcc: error: unrecognized command line option '-msse'; did you mean '-fdse'?
make[2]: *** [src/External/CMakeFiles/external.dir/build.make:1551: src/External/CMakeFiles/external.dir/dumb/it/loadptm.o] Error 1
/build/source/src/External/email/wxEmailMessage.cpp: In member function 'void wxEmailMessage::DoAddAttachment(const wxString&, wxString&) const':
/build/source/src/External/email/wxEmailMessage.cpp:102:34: warning: ignoring return value of 'size_t fread(void*, size_t, size_t, FILE*)', declared with attribute warn_unused_result [-Wunused-result]
         fread(buffer, 1, len, fp);
                                  ^
make[1]: *** [CMakeFiles/Makefile2:308: src/External/CMakeFiles/external.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/s72hri9hsayzk1z919gm18jxpqa9qr89-slade-git-3.1.2.2018.01.29.drv' failed with exit code 2
error: build of '/nix/store/s72hri9hsayzk1z919gm18jxpqa9qr89-slade-git-3.1.2.2018.01.29.drv' failed
```
