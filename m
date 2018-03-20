From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.luaevent: 0.4.3 -> 0.4.4
Date: Tue, 20 Mar 2018 23:00:33 +0000
Message-ID: <37498.c374786103@nixpkgs.nixlore.dev>
In-Reply-To: <37498@nixpkgs.nixlore.dev>
References: <37498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37498#issuecomment-374786103
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37498&attempt_id=5f82fc3f-136d-4334-bc45-9784d5161d6a)

Attempted: lua51Packages.luaevent

Partial log (click to expand)
```
      _buffer_event_push in buffer_event.o
      _event_buffer_read in event_buffer.o
      _event_buffer_write in event_buffer.o
      _getSocketFd in luaevent.o
      _luaevent_addevent in luaevent.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:25: all] Error 1
builder for '/nix/store/bwscn4zaf754aggydkly4ddcjh4bbcks-lua5.1-luaevent-0.4.4.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/bwscn4zaf754aggydkly4ddcjh4bbcks-lua5.1-luaevent-0.4.4.drv' failed
```
