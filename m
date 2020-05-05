From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS manual: Running Tests example fails
Date: Tue, 05 May 2020 22:06:38 +0000
Message-ID: <72902.c624331984@nixpkgs.nixlore.dev>
In-Reply-To: <72902@nixpkgs.nixlore.dev>
References: <72902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72902#issuecomment-624331984
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak were you per chance running another virtualbox image at the time of the build? 
When that is the case, I run into
```
ioctl(KVM_CREATE_VM) failed: 16 Device or resource busy
qemu-system-x86_64: failed to initialize KVM: Device or resource busy
```

https://www.agix.com.au/kvm-error-ioctlkvm_create_vm-failed-16-device-or-resource-busy/
