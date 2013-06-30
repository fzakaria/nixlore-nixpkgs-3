From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATI driver trouble
Date: Sun, 30 Jun 2013 16:04:47 +0000
Message-ID: <687.c20249501@nixpkgs.nixlore.dev>
In-Reply-To: <687@nixpkgs.nixlore.dev>
References: <687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/687#issuecomment-20249501
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi offline, long time no see, must have a drink sometime soon..

As long as we are making symbolic link.. first file has to exists?
I do not have this file /run/opengl-driver/lib/fglrx_dri.so

But...

``` bash
$ sudo find / -name "fglrx_dri.so"
/nix/store/fcdfkrbdva5hrnn1yccynb7nfrajlz73-ati-drivers-12-8-3.9.7/lib/dri/fglrx_dri.so
/nix/store/8r0vgsg12ivzc65d9hzdbp12iad1idcr-ati-drivers-10-11-x86-3.2.47/lib/dri/fglrx_dri.so
/nix/store/8r0vgsg12ivzc65d9hzdbp12iad1idcr-ati-drivers-10-11-x86-3.2.47/lib/fglrx_dri.so
/nix/store/22x4zl06vcqcm6zqy4dgcb0wfkpjzm46-system-path/lib/fglrx_dri.so
/nix/store/h0ljnh0f7wxmkxmzh89410dp6q63nq8c-system-path/lib/fglrx_dri.so
/nix/store/krivnksqcrsd7bkc3z1jdrnzycvprxxq-ati-drivers-13-4-3.2.47/lib/dri/fglrx_dri.so
/nix/store/dh6dy7931sg7f1vcirr72kga301z79hj-ati-drivers-12-8-3.2.47/lib/dri/fglrx_dri.so
/nix/store/4r5hn39ph1zygsiqvvivdccyf8wcayia-ati-drivers-12-8-3.8.13/lib/dri/fglrx_dri.so
/nix/store/3dynw02g31gn48yghxm29jirrjkc5jvn-ati-drivers-10-11-x86-3.2.47/lib/dri/fglrx_dri.so
/nix/store/3dynw02g31gn48yghxm29jirrjkc5jvn-ati-drivers-10-11-x86-3.2.47/lib/fglrx_dri.so
/nix/store/8g3dn76rfs888rgyqv6rabyybhyvfyjb-ati-drivers-10-11-x86-3.2.47/lib/dri/fglrx_dri.so
/nix/store/8g3dn76rfs888rgyqv6rabyybhyvfyjb-ati-drivers-10-11-x86-3.2.47/lib/fglrx_dri.so
/nix/store/424f2skpwvnhdjidvhz8kqlcbc2n4a0a-kernel-modules/lib/fglrx_dri.so
/nix/store/p012n8r579h7iz4ihngczkgnnaix5np2-ati-drivers-12-8-3.2.47/lib/dri/fglrx_dri.so
/nix/store/ccfv7jy0qf5yj0jf4bivr0vjh9nf3kzi-kernel-modules/lib/fglrx_dri.so
/nix/store/ggd77pm48k2a2x7hsb5x3w5i7j11fjk4-ati-drivers-10-11-x86-3.2.47/lib/dri/fglrx_dri.so
/nix/store/ggd77pm48k2a2x7hsb5x3w5i7j11fjk4-ati-drivers-10-11-x86-3.2.47/lib/fglrx_dri.so
/nix/store/5pwslr35xdqws9xgv85njrr1pgymaad0-ati-drivers-12-8-3.2.47/lib/dri/fglrx_dri.so
/nix/store/2ga2ly9wixaa2g2xc616cq4plhg1y9gw-kernel-modules/lib/fglrx_dri.so
/nix/store/qc2zadlk3hd6dnfrlzcikqpnzajdy7ni-ati-drivers-13-4-3.4.47/lib/dri/fglrx_dri.so
/nix/store/jf9g9rl0g22a6f76rnjlq78b5rwdybpd-system-path/lib/fglrx_dri.so
/nix/store/g3sy1b6d9l6fsvn60n5i7l6c22nzfhs3-system-path/lib/fglrx_dri.so
/nix/store/731q360h0s2hh3qvrpsdi6z56ah8q068-ati-drivers-12-8-3.4.47/lib/dri/fglrx_dri.so
/nix/store/q0ncxama03rk88lbpnz1gmypzlrdyrkk-ati-drivers-13-4-3.8.13/lib/dri/fglrx_dri.so
/nix/store/cx7i69cjsgrqhy0xw2n7ssgv1gi2qxb3-kernel-modules/lib/fglrx_dri.so
```
